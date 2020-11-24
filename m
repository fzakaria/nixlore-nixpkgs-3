From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix vulkan icd filename
Date: Tue, 24 Nov 2020 12:32:46 +0000
Message-ID: <86834.r537445656@nixpkgs.nixlore.dev>
In-Reply-To: <86834@nixpkgs.nixlore.dev>
References: <86834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86834#pullrequestreview-537445656
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Like mentioned here https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-624124497 tools should not rely on filenames, therefore this change should not break anything, but then again this change should not be required.

Reviewed-by: baracoder <baracoder@users.noreply.github.com>
