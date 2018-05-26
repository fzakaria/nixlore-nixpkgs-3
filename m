From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update policy of linux_latest in stable channels
Date: Sat, 26 May 2018 17:18:04 +0000
Message-ID: <41100.c392275355@nixpkgs.nixlore.dev>
In-Reply-To: <41100@nixpkgs.nixlore.dev>
References: <41100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41100#issuecomment-392275355
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux does not have an official out-of-tree module API, so `linux_latest` breaking on out-of-tree modules isn't something that Nixpkgs (neither stable nor unstable) should be concerned about. People who need `zfs` or `nvidia` or other out-of-tree modules should not be using `linux_latest`.
