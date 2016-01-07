From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Thu, 07 Jan 2016 13:04:14 +0000
Message-ID: <11668.c169658095@nixpkgs.nixlore.dev>
In-Reply-To: <11668@nixpkgs.nixlore.dev>
References: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668#issuecomment-169658095
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn I've finally backported the option to pick the import directory to the 15.09 channel (without setting the new default), see 788f56ae153074acdc92994680720501ec93e4d5.

Sorry for taking a while and thanks!
