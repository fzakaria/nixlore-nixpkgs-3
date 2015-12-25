From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: add initial pulseaudio support
Date: Fri, 25 Dec 2015 09:34:06 +0000
Message-ID: <11927.c167214190@nixpkgs.nixlore.dev>
In-Reply-To: <11927@nixpkgs.nixlore.dev>
References: <11927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11927#issuecomment-167214190
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is that depending on libpulse doesn't mean you are forced to use pulse. There is no binary cache for overriden packages, and like you said building takes a while. IMO, wine should just depend on libpulse without it being an option.
