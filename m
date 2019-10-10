From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.2.6 -> 0.2.7
Date: Thu, 10 Oct 2019 10:35:29 +0000
Message-ID: <70706.r299970430@nixpkgs.nixlore.dev>
In-Reply-To: <70706@nixpkgs.nixlore.dev>
References: <70706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70706#pullrequestreview-299970430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [CHANGELOG](https://github.com/PipeWire/pipewire/blob/0.2.7/NEWS#L1-L17), the only relevant point seems to be the one regarding Alsa and the plug-in appears to build – it was just a [switch](https://github.com/PipeWire/pipewire/commit/37613b67ba52b5ad4e81d7ea38adc04027d9f9e5) to non-deprecated headers.
