From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Wed, 18 Feb 2026 20:37:47 +0000
Message-ID: <475318.c3923092379@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3923092379
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260218203747.UCOikCXDLGfWWtClpsaTiVJ5OGOpWdVRKgY53fQkGJk@z>

I didn't really fully test webgl / webgpu but that's a good catch I also noticed something similar not completely working, probably just some missing libraries / simple build fix needed. I will look into this when I have the time. It's also probably good to test the browser in depth, which I didn't do yet. I only tested common functionality :+1:
