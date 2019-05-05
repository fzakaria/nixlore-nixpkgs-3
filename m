From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speech-denoiser: init at unstable-07-10-2019
Date: Sun, 05 May 2019 03:23:37 +0000
Message-ID: <60445.c489385486@nixpkgs.nixlore.dev>
In-Reply-To: <60445@nixpkgs.nixlore.dev>
References: <60445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60445#issuecomment-489385486
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we `rnnoise-nu` is included in a subdirectory and to avoid dealing with ltmain.sh & co, we could package it separately. Would you mind checking whether https://github.com/marsam/nixpkgs/commit/cd514de42df works for you?
