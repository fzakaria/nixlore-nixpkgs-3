From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable schedutil cpufreq governor in default kernel builds?
Date: Mon, 18 Jun 2018 14:28:02 +0000
Message-ID: <41003.c398073204@nixpkgs.nixlore.dev>
In-Reply-To: <41003@nixpkgs.nixlore.dev>
References: <41003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41003#issuecomment-398073204
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module takes a generic string, as long as you drop the scheduler in there, it should be fine. I see no actual checks against the value in NixOS...
