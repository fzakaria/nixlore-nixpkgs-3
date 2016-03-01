From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crontab not able to read a user crontab from a file
Date: Tue, 01 Mar 2016 19:32:58 +0000
Message-ID: <7730.c190866147@nixpkgs.nixlore.dev>
In-Reply-To: <7730@nixpkgs.nixlore.dev>
References: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-190866147
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm  On NixOS, cron is enabled by setting `services.cron.enable`, which provides the setuid wrapper.
