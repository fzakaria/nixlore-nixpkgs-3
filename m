From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Fri, 08 Nov 2019 22:17:43 +0000
Message-ID: <34603.c552011579@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-552011579
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your sharing your configuration.

This configuration is somewhat undesirable though because I don't use a fix setup and the scaling I need would change based on the monitors I have at my disposition.

My use-case is that of a student walking around campus with its laptop and connecting it to various displays with different resolutions and DPIs.

For instance, I need scaling for my laptop's display (15" 4k at 1.5 scale, effectively 2560x1440) while I also use standard 1080p monitors that do not require scaling.

> Is there a reason that the above options aren't the default in NixOS when services.xserver.dpi is above a certain value?

While not a bad solution, __the proposed solution is constrained to a homogeneous environment__.

Not to lessen the efforts made by the contributors to the project, but it _just works™_ on Manjaro (and probably other distros), without any explicit configurations or environment variables (so it is feasible, but how?)
