From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code C# Extension cannot find Mono
Date: Sat, 08 Sep 2018 08:59:44 +0000
Message-ID: <44999.c419625099@nixpkgs.nixlore.dev>
In-Reply-To: <44999@nixpkgs.nixlore.dev>
References: <44999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44999#issuecomment-419625099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just add `autoPatchelfHook` in `nativeBuildInputs` and add missing libraries `buildInputs` as `autoPatchelfHook` reports them.
