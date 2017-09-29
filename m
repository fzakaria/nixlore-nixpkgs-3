From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Fri, 29 Sep 2017 06:18:16 +0000
Message-ID: <29715.c333040701@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-333040701
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I think you need to add `patchelf` among gcc's inputs:

    patching script interpreter paths in /nix/store/aa8wbvr9b5sx4m2x3dzqymyw8i5x2v1q-gcj-6.4.0-info
    /nix/store/l1pdvl3yylngm46qzxwnywhdc9gsszzx-stdenv-darwin/setup: line 99: patchelf: command not found
    /nix/store/l1pdvl3yylngm46qzxwnywhdc9gsszzx-stdenv-darwin/setup: line 99: patchelf: command not found
    builder for ‘/nix/store/lvxhrczzzb97qldkw26zgr62zya19yp7-gcj-6.4.0.drv’ failed with exit code 127
