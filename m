From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-community: add IntelliJ keyword to the longDescription
Date: Tue, 02 Oct 2018 07:02:28 +0000
Message-ID: <47650.c426169947@nixpkgs.nixlore.dev>
In-Reply-To: <47650@nixpkgs.nixlore.dev>
References: <47650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47650#issuecomment-426169947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47650&attempt_id=3cb9a638-7646-4972-9829-ed5a3a6e0481)

Attempted: jetbrains.idea-community

Partial log (click to expand)
```
shrinking /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/idea-community-2018.2.4/plugins/android/lib/libwebp/linux/libwebp_jni64.so
shrinking /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/idea-community-2018.2.4/plugins/android/lib/libwebp/linux/libwebp_jni.so
strip is hashed (/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip)
stripping (with command strip and flags -S) in /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/libexec  /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/bin
patching script interpreter paths in /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4
/nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/idea-community-2018.2.4/bin/idea.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/idea-community-2018.2.4/bin/format.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4/idea-community-2018.2.4/bin/inspect.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4...
/nix/store/fw7w74h9x1bdciqd1qpa1iz5c1m6bl8j-idea-community-2018.2.4
```
