From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BOINC client package: please add to client the UI manager
Date: Mon, 23 May 2016 00:07:46 +0000
Message-ID: <13987.c220865022@nixpkgs.nixlore.dev>
In-Reply-To: <13987@nixpkgs.nixlore.dev>
References: <13987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13987#issuecomment-220865022
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an update caused boincmgr to not be compiling successfully. The newer boinc releases require wxGTK-3 to be compiled with webkit and webview support. Without it, boincmgr won't be built.
