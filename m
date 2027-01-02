From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 02:13:18 +0000
Message-ID: <519141.rc5120131115@nixpkgs.nixlore.dev>
In-Reply-To: <519141.patch.c0fc24aeadf3@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.patch.c0fc24aeadf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120131115
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102021318.wIBoKGZK_w5hJObjnBrx4QdMk7XrZwdVUf05CwxIsLM@z>

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

Note to future selves: this commit is also removing a bunch of unused code. If this is usually how you've been doing it, it's fine, but a tad confusing until realizing. 😉

(I did think it was worth pointing out, though.)
