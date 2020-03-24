From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 10:58:16 +0000
Message-ID: <83234.c603171397@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603171397
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the files seem to be OK - of the ones you posted, only `QuartusLiteSetup` doesn't have the correct hash. Does the original file have an md5 hash of `068DECCE4E35984AB8B49410FD47405B
`? This is what mine has, and what is listed on Intel's download page (for me at least).

Are you getting errors for the other files as well?
