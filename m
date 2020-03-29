From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Sun, 29 Mar 2020 21:48:00 +0000
Message-ID: <83713.c605707068@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-605707068
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged in 19.09 370d3af0c40c30f1dad763c35a2db637f70e6176 but reverted because applications had issues. We fixed those during 20.03 development so it is still disabled.
