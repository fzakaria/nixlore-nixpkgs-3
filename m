From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 uses non-standard ICD filename
Date: Tue, 05 May 2020 15:28:31 +0000
Message-ID: <86620.c624124497@nixpkgs.nixlore.dev>
In-Reply-To: <86620@nixpkgs.nixlore.dev>
References: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-624124497
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: According to [this](https://vulkan.lunarg.com/doc/sdk/1.0.61.1/windows/LoaderAndLayerInterface.html)  the file names don't have to to follow any schema

> The following section discusses the details of the ICD Manifest JSON file format. The JSON file itself does not have any requirements for naming. The only requirement is that the extension suffix of the file is ".json".
