From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth fails to connect after resume
Date: Fri, 22 Jun 2018 13:42:36 +0000
Message-ID: <41912.c399446774@nixpkgs.nixlore.dev>
In-Reply-To: <41912@nixpkgs.nixlore.dev>
References: <41912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41912#issuecomment-399446774
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely this bug, that I just ran into as well: https://bugzilla.redhat.com/show_bug.cgi?id=1534857

An [upstream patch](https://marc.info/?l=linux-bluetooth&m=151801178209679&w=2) for this issue exists, and should probably be applied to our bluez.
