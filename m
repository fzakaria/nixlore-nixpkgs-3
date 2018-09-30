From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openra: 20180307 -> 20180923
Date: Sun, 30 Sep 2018 15:52:04 +0000
Message-ID: <47545.c425730501@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545#issuecomment-425730501
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 this is exactly the error you encounter, when not running with the TERM variable set to xterm. This is a known bug in the mono runtime. See more at <https://github.com/mono/mono/issues/6752>.
