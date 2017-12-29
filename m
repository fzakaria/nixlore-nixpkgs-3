From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Clean, reducing duplication
Date: Fri, 29 Dec 2017 23:47:55 +0000
Message-ID: <33188.c354513613@nixpkgs.nixlore.dev>
In-Reply-To: <33188@nixpkgs.nixlore.dev>
References: <33188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33188#issuecomment-354513613
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I differed the native derivations of the default version, and nothing interesting is different: just argument order and extra `nativeBuildInputs` for cross.
