From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Tue, 03 Apr 2018 10:00:22 +0000
Message-ID: <38024.c378196550@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-378196550
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ideal case would be to build most of the code, then provide a wrapper that uses prebuilt code and a fixed predownloaded dataset to provide the functionality. If libpostal builds quickly, maybe just fixing the dataset and rebuilding every time is also fine.
