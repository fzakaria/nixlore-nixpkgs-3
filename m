From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 23 Feb 2020 07:35:43 +0000
Message-ID: <61253.c590036061@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-590036061
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvidia issue with opencv is also affecting several other packages (Geary for one) when opencv is installed with nonfree enabled. https://devtalk.nvidia.com/default/topic/1066111/cuda-setup-and-installation/nvidiaopticalflow-header-missing-opencv/ suggests we can update the opencv package to pull in the headers from here: https://github.com/NVIDIA/NVIDIAOpticalFlowSDK
