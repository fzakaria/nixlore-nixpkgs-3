From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sat, 07 Sep 2019 04:07:13 +0000
Message-ID: <60833.c529070298@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-529070298
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ivan for the review! One other thing that I tested is to install chromium with widevine and then run garbage collection. Chromium continued to work after GC. I did this out of paranoia that necessary dependencies wouldn't be held onto with the `runCommand` derivation.
