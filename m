From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heavy screen flickering in recording
Date: Thu, 12 Jul 2018 21:57:46 +0000
Message-ID: <43434.c404663696@nixpkgs.nixlore.dev>
In-Reply-To: <43434@nixpkgs.nixlore.dev>
References: <43434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43434#issuecomment-404663696
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try setting `services.xserver.useGlamor = true;` in the NixOS configuration?
