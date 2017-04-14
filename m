From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 16:26:21 +0000
Message-ID: <23026.c294185064@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294185064
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would really help for groups trying to deliver production infrastructure in EC2 on top of NixOS. The current cycle times for development work with AMI based deployments is >30 minutes. This reduces the number of iterations I can do during a work day. Thanks again for your work @copumpkin, looking forward to faster infrastructure builds in the future!
