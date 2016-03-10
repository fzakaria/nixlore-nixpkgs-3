From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 12:57:45 +0000
Message-ID: <13809.c194830733@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-194830733
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, given that by construction we must check hashes, assuming we have good hashes, the only remaining issue is a potential privacy leak. Not necessarily as big of a deal as integrity, but when people care they generally do care.
