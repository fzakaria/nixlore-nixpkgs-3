From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix store path copying in Google Compute Engine image build
Date: Wed, 05 Apr 2017 23:16:37 +0000
Message-ID: <24264.c292024225@nixpkgs.nixlore.dev>
In-Reply-To: <24264@nixpkgs.nixlore.dev>
References: <24264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24264#issuecomment-292024225
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin, @clefru: Now that the 9p fix has been applied (if I
understand #24143 correctly), do you think that this patch and the
corresponding patch for the Azure images (commit
097ef6e435d5b3fcde92e67abbaaaaaf05c0723d) should be reverted, as they
only masked the problem, and will do so again if the 9p issue
reappears?
