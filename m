From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Tue, 05 Jan 2016 17:45:09 +0000
Message-ID: <9912.c169077724@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-169077724
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've faced this issue with 3.18.24 kernel and nvidia 352.55 driver. Switching to to 4.3 kernel seems resolved this (I can't be certain but at least now I can run Chromium, Firefox while VirtualBox running).  Thank you, pals!
