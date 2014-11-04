From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde-frameworks-5.3.0 / plasma-5.0.2
Date: Tue, 04 Nov 2014 22:46:34 +0000
Message-ID: <4459.c61729342@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459#issuecomment-61729342
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, everything builds, but the runtime is a mess. Upstream just assumes that everything is installed in the same prefix. Is there a systematic solution to this problem, or do I just patch on a case-by-case basis?
