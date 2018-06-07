From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.50 -> 1.4.60
Date: Thu, 07 Jun 2018 13:31:03 +0000
Message-ID: <41630.c395420923@nixpkgs.nixlore.dev>
In-Reply-To: <41630@nixpkgs.nixlore.dev>
References: <41630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41630#issuecomment-395420923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41630&attempt_id=0169a8a8-ac21-46ec-a831-33719001c288)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/0k11fyk38va95k6s274j58xac8crlxvq-aws-sdk-cpp-1.4.60
head: write error: Broken pipe
checking for references to /build in /nix/store/0k11fyk38va95k6s274j58xac8crlxvq-aws-sdk-cpp-1.4.60...
shrinking RPATHs of ELF executables and libraries in /nix/store/vd9yxlplf9fmr2pgjddiv85ifz6zcvmj-aws-sdk-cpp-1.4.60-dev
patching script interpreter paths in /nix/store/vd9yxlplf9fmr2pgjddiv85ifz6zcvmj-aws-sdk-cpp-1.4.60-dev
checking for references to /build in /nix/store/vd9yxlplf9fmr2pgjddiv85ifz6zcvmj-aws-sdk-cpp-1.4.60-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c8ahs67kdzbbqr124cndrqila7aqxw2b-aws-sdk-cpp-1.4.60-debug
patching script interpreter paths in /nix/store/c8ahs67kdzbbqr124cndrqila7aqxw2b-aws-sdk-cpp-1.4.60-debug
checking for references to /build in /nix/store/c8ahs67kdzbbqr124cndrqila7aqxw2b-aws-sdk-cpp-1.4.60-debug...
/nix/store/0k11fyk38va95k6s274j58xac8crlxvq-aws-sdk-cpp-1.4.60
```
