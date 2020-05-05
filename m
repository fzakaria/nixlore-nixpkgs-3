From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 uses non-standard ICD filename
Date: Tue, 05 May 2020 16:02:03 +0000
Message-ID: <86620.c624144027@nixpkgs.nixlore.dev>
In-Reply-To: <86620@nixpkgs.nixlore.dev>
References: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-624144027
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for the notification. I'll update nixGL so it wildcards on `nvidia*.json` instead.
