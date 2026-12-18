From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Fri, 18 Dec 2026 02:28:52 +0000
Message-ID: <585954.c7828106856@nixpkgs.nixlore.dev>
In-Reply-To: <585954@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#issuecomment-7828106856
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need this on staging-next to unbreak yt-dlp. I've cherry picked this commit and added another commit to avoid non-darwin rebuilds, the second commit can then be reverted on staging. https://github.com/NixOS/nixpkgs/pull/604032
