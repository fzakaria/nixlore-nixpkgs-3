From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Fri, 08 Apr 2016 02:40:19 +0000
Message-ID: <14417.c207183668@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207183668
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astsmtl I tried  `pasystray` with this PR and couldn't reproduce your issue.
I checked `pasystray` source to see if it was using any of the variables patched and couldn't find any reference.
Is there any special action that trigger the bug?
