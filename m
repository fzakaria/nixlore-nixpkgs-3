From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Sun, 30 Aug 2020 06:51:41 +0000
Message-ID: <17411.c683383977@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-683383977
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is netConf supposed to replace configuration of backend that user uses?
For example, I am trying to use sane-airscan, it has its own config file in /etc/sane.d/airscan.conf. How netConf can know about it and create the config with my parameters which are not just simple IP address?
