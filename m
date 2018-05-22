From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-timesyncd.service: use the correct server list
Date: Tue, 22 May 2018 16:17:52 +0000
Message-ID: <40919.c391051697@nixpkgs.nixlore.dev>
In-Reply-To: <40919@nixpkgs.nixlore.dev>
References: <40919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40919#issuecomment-391051697
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I wonder if it's worth adding a note about this, in case somebody is relying on `services.ntp.servers` & not being aware of the more appropriate `networking.timeServers` option?
