From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Tue, 07 Jan 2020 20:23:00 +0000
Message-ID: <55531.c571755272@nixpkgs.nixlore.dev>
In-Reply-To: <55531@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#issuecomment-571755272
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Making driver overrideable is a good suggestion, thanks! I think it's not a difficult change to add here. The approach is motivated by trying to minimize redundancy between the driver and the wrapper.
