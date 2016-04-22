From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: run in foreground so we can avoid the ugly postStart hack
Date: Fri, 22 Apr 2016 10:12:30 +0000
Message-ID: <14881.c213367173@nixpkgs.nixlore.dev>
In-Reply-To: <14881@nixpkgs.nixlore.dev>
References: <14881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14881#issuecomment-213367173
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like nscd lacks sd_notify support ... too bad
