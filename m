From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Replace most options with toINI
Date: Sat, 16 Mar 2019 01:10:36 +0000
Message-ID: <57716.c473484820@nixpkgs.nixlore.dev>
In-Reply-To: <57716@nixpkgs.nixlore.dev>
References: <57716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57716#issuecomment-473484820
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse There is not really a way for `passwordFile` because sadly, ini files don't support includes.
Exposing the database stuff to the user sounds appealing, but I don't really see an upside. The key names are almost the same and the guidance the user gets by getting errors when i.e. using invalid field names is not it imo.
