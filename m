From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: Add option to enable x11grab support.
Date: Wed, 18 Jul 2012 13:36:04 +0000
Message-ID: <54.c7068889@nixpkgs.nixlore.dev>
In-Reply-To: <54@nixpkgs.nixlore.dev>
References: <54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54#issuecomment-7068889
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Can we also add alsa support by including alsaLib? 

EDIT: I should mention why. For screencasts, with alsa support you can capture audio at the same time and even using pulse loopback devices to capture the (monitor) output of the sound device along with the input (e.g. microphone). I'm sure there are other uses too.
