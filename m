From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Thu, 12 Dec 2019 22:02:31 +0000
Message-ID: <72418.c565206936@nixpkgs.nixlore.dev>
In-Reply-To: <72418@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#issuecomment-565206936
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While it is a somewhat a matter of preference, I prefer to have lazy evaluation manage what does and does not need to be downloaded.

Download is lazy already due `optional`, I do not see benefit here.
