From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikitlearn
Date: Thu, 28 Sep 2017 20:11:52 +0000
Message-ID: <29780.c332950411@nixpkgs.nixlore.dev>
In-Reply-To: <29780@nixpkgs.nixlore.dev>
References: <29780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29780#issuecomment-332950411
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your report.

`scikitlearn` has been updated from 0.18.1 to 0.19.0 (https://github.com/NixOS/nixpkgs/commit/1ff237912ae5c1c1daa14f2106394e124279ce46). This version builds for me.

Since you're on the 17.09 channel, you could update the channel to get the newer version.
