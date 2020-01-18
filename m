From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sat, 18 Jan 2020 22:51:41 +0000
Message-ID: <77868.c575945535@nixpkgs.nixlore.dev>
In-Reply-To: <77868@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#issuecomment-575945535
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does fetchFromGithub get releases? I forgot.

Any alternative to setting the PATH for all the scripts?

On 19 January 2020 08:29:05 GMT+11:00, ajs124 <notifications@github.com> wrote:
>ajs124 requested changes on this pull request.
>
>No idea if `wrapProgram` is intended to be used like that.
>
>> +, utillinux
>+, gnused
>+, gnugrep
>+, squashfsTools
>+, cpio
>+, binutils
>+, gzip
>+, bzip2
>+, lz4
>+, lzop
>+, zstd
>+, xz
>+}:
>+
>+stdenv.mkDerivation rec {
>+  name = "dracut";
>
>why name and not pname?
>
>> +, gnugrep
>+, squashfsTools
>+, cpio
>+, binutils
>+, gzip
>+, bzip2
>+, lz4
>+, lzop
>+, zstd
>+, xz
>+}:
>+
>+stdenv.mkDerivation rec {
>+  name = "dracut";
>+  version = "049";
>+  src = fetchurl {
>
>Is there a reason why you didn't use fetchFromGitHub?
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/77868#pullrequestreview-344963396

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
