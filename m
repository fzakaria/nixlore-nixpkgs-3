From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: init at 2.0.0
Date: Fri, 10 Apr 2020 17:49:28 +0000
Message-ID: <84898.c612142328@nixpkgs.nixlore.dev>
In-Reply-To: <84898@nixpkgs.nixlore.dev>
References: <84898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84898#issuecomment-612142328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely your environments are polluted by wrapped programs. If it has any sort of file chooser it will likely crash without the gtk schema.
