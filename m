From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Mon, 05 Feb 2018 14:24:34 +0000
Message-ID: <34459.c363098937@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-363098937
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good to know thank you! Is that why zfsUnstable works?

Also, vbox guest additions should be fixed with this:

https://www.virtualbox.org/changeset/70625/vbox

But I'm not sure where in the pipeline it would go-- it modifies files that seem to exist under different names in the extracted ISO? Anyway maybe that's enough for someone to fix things.
