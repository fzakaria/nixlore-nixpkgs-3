From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 24 Dec 2026 04:04:42 +0000
Message-ID: <552103.c8019934799@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-8019934799
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing, and that might be an upstream issues is that the provisioning isn't as declarative as we are used to from NixOS. If you drop a key or never set it in your settings of an object that key will not be deleted / reset to the default value of the the system. For example ticking the SCIM provisioning box on a domain in the UI and then rerunning the provisioning script will not untick the box. This is also an issue with other options and I'm honestly not sure what to think of it. Reminds me of the "fun" ofansible/salt/puppet/… .
