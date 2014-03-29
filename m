From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Proper separation between build and runtime outputs
Date: Sat, 29 Mar 2014 20:31:37 +0000
Message-ID: <2063.c39008017@nixpkgs.nixlore.dev>
In-Reply-To: <2063@nixpkgs.nixlore.dev>
References: <2063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2063#issuecomment-39008017
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this particular lib needs ./bootstrap as they are doing some templating even before autotools kicks in
