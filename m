From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Thu, 04 Jun 2020 21:00:41 +0000
Message-ID: <67229.c639113864@nixpkgs.nixlore.dev>
In-Reply-To: <67229@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229#issuecomment-639113864
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vim plugin list supports aliasing, so you can define a custom name for your plugin. Why do you want to pin the plugin to a specific repository version? That way you lose the benefit of regular semi-automatic updates.
