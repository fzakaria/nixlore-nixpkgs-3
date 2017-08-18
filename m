From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip is missing photosmart printers
Date: Fri, 18 Aug 2017 02:17:05 +0000
Message-ID: <27740.c323241690@nixpkgs.nixlore.dev>
In-Reply-To: <27740@nixpkgs.nixlore.dev>
References: <27740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27740#issuecomment-323241690
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would've been helpful if print drivers was collected in a attribute set like eg. `dictdDBs`. Then the `services.printing.drivers` documentation could refer to that set.

@code-ape btw: I think you need  `services.avahi.publish.userServices = true` also to get auto discovery to work (When I did that firefox crashed on opening the print dialog though. Could've been something else ofc.)

Close this issue if things worked out?
