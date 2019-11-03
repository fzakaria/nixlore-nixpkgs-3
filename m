From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexibee: 2019.3.0.3 -> 2019.3.0.7 and adding the server binary
Date: Sun, 03 Nov 2019 15:36:05 +0000
Message-ID: <72428.c549148821@nixpkgs.nixlore.dev>
In-Reply-To: <72428@nixpkgs.nixlore.dev>
References: <72428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72428#issuecomment-549148821
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `flexibee-server` ends up with error:

Yes, this will be run as a service under a specific user and systemd is needed to create these temporary files. It is a really nasty piece of software sadly.

Service module is coming :)
