From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel iwlwifi stopped working with kernel 4.13
Date: Sat, 14 Oct 2017 13:27:36 +0000
Message-ID: <29806.c336634972@nixpkgs.nixlore.dev>
In-Reply-To: <29806@nixpkgs.nixlore.dev>
References: <29806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29806#issuecomment-336634972
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got my wifi card working again, after the iwl release yesterday. Strange thing is: I had to enable `hardware.enableRedistributableFirmware`, for the updated `firmwareLinuxNonfree` package to even be built. I definitely haven't had to do this before. And I'm still not sure, if I even need the updated release. Did the default for this change, somehow?

What's the best course forward? Should we enable redistributable firmware by default?
