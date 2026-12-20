From: "as3ii" <as3ii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.2.0
Date: Sun, 20 Dec 2026 16:49:50 +0000
Message-ID: <604538.c7890629038@nixpkgs.nixlore.dev>
In-Reply-To: <604538@nixpkgs.nixlore.dev>
References: <604538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604538#issuecomment-7890629038
X-GitHub-Login: as3ii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the build fails when enabling vulkan: cmake tries to pull stuff from github
