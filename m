From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avldrums is packaged twice
Date: Sun, 29 Mar 2020 09:51:22 +0000
Message-ID: <83649.c605611265@nixpkgs.nixlore.dev>
In-Reply-To: <83649@nixpkgs.nixlore.dev>
References: <83649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83649#issuecomment-605611265
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose the same approach as in Python. In case its plugins, put them in the plugin set. In case its only application, put them in top-level, if both, put them in plugins and offer a top-level reference.
