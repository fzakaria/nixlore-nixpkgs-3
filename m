From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.67 -> 390.77
Date: Tue, 14 Aug 2018 10:21:55 +0000
Message-ID: <44822.c412825542@nixpkgs.nixlore.dev>
In-Reply-To: <44822@nixpkgs.nixlore.dev>
References: <44822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44822#issuecomment-412825542
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to note that `linuxLatest` is now at 4.18, which has [known incompatibility](https://devtalk.nvidia.com/default/topic/1036869/linux/driver-390-67-not-compiling-in-kernel-4-18-rc2/) with the 390.67 nvidia driver, i.e. `linuxLatest.nvidia_x11` is currently broken until this PR is in (which I've tested, does not have the same problem).
