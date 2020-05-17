From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geekbench5 don't find compute devices
Date: Sun, 17 May 2020 01:01:34 +0000
Message-ID: <87990.c629727028@nixpkgs.nixlore.dev>
In-Reply-To: <87990@nixpkgs.nixlore.dev>
References: <87990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87990#issuecomment-629727028
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My next step would be to add `ocl-icd` as dependency and to the PATH. It works in BOINC.
