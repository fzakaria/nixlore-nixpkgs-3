From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cjdns needs grsec permissions added
Date: Fri, 04 Nov 2016 14:56:22 +0000
Message-ID: <20146.c258453523@nixpkgs.nixlore.dev>
In-Reply-To: <20146@nixpkgs.nixlore.dev>
References: <20146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20146#issuecomment-258453523
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. You can reign in the caps via the `serviceConfig.CapabilityBoundingSet` option and related options (or via MAC of course).
