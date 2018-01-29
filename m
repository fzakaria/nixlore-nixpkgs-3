From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 29 Jan 2018 13:57:37 +0000
Message-ID: <34383.c361252723@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-361252723
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn: Please see https://www.phoronix.com/scan.php?page=article&item=linux-retpoline-benchmarks&num=1 for performance numbers, thanks to the awesomely hardworking Michael Larabel. The change references in the PR above should be equivalent to switching from the "Retpoline" numbers to the "Retpoline + GCC" numbers. Yes, the impact is significant.
