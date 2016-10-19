From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mismatch between /etc/systemd/user and /run/current-system/sw/lib/systemd/user
Date: Wed, 19 Oct 2016 10:55:00 +0000
Message-ID: <19110.c254779898@nixpkgs.nixlore.dev>
In-Reply-To: <19110@nixpkgs.nixlore.dev>
References: <19110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19110#issuecomment-254779898
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think `/run/current-system/sw/lib/systemd/user` should be added to systemd's `data_unit_paths`?
