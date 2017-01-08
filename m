From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 08 Jan 2017 12:54:34 +0000
Message-ID: <21403.c271149325@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-271149325
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have prior art in automatic partitioning? Igninition from coreos state to run only once. They use a dummy disk: https://coreos.com/ignition/docs/latest/what-is-ignition.html#ignition-only-runs-once. Can we solve the problem by restricting nixpart to GPT?
