From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Sun, 24 Sep 2017 14:55:37 +0000
Message-ID: <29703.c331715288@nixpkgs.nixlore.dev>
In-Reply-To: <29703@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#issuecomment-331715288
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather do it after the backup service is changed to use a systemd timer. I think there has already been some work in that direction, so I could use that as part of a separate PR.
