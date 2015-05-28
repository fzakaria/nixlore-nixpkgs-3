From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simple EC2 user-data VM test
Date: Thu, 28 May 2015 04:42:36 +0000
Message-ID: <8013.c106167849@nixpkgs.nixlore.dev>
In-Reply-To: <8013@nixpkgs.nixlore.dev>
References: <8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8013#issuecomment-106167849
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR with a cleaner approach to emulating the metadata service. The only thing preventing me from merging now is the commented-out line in `Machine.pm`. If anyone can comment on what the reasons are for that, I can move ahead with my evil plans to conquer all of AWS with NixOS.
