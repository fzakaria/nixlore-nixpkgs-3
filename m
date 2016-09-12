From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Mon, 12 Sep 2016 21:29:30 +0000
Message-ID: <18041.c246500198@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-246500198
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've found an open-source code drop from DisplayLink here: https://github.com/DisplayLink/evdi. This brings us closer to have no binary blobs and also fixes build on newer kernels. Give it a try now!
