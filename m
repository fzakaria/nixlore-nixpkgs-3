From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix build with CUDA
Date: Wed, 02 Oct 2019 07:37:27 +0000
Message-ID: <69509.c537374681@nixpkgs.nixlore.dev>
In-Reply-To: <69509@nixpkgs.nixlore.dev>
References: <69509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69509#issuecomment-537374681
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented this another way (we use `cudatoolkit_joined_cc` and  environment variable for this): fixed in 46b7933d9a21e67c52c7a9c31af057e607170349. Still, thanks!
