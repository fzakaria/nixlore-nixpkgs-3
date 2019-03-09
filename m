From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Sat, 09 Mar 2019 14:07:54 +0000
Message-ID: <56973.c471180740@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#issuecomment-471180740
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas Thanks for the infos regarding incremental compilation. I'll look into it.
Also, from what I am reading, the nvidia support requires patching libva-vdpau so is not related to the PR. Having no Nvidia GPU at hand, I wont be able to do the job.

@colemickens is the current state of the PR what you have in mind ? Could you check if it works ok with the non-stable channels ? I dont have the cpu power to build them in a reasonable time.
