From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Tue, 10 Sep 2019 09:11:03 +0000
Message-ID: <62635.c529846798@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-529846798
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: The Azure images are old and there are issues with them:
> 
> I can confirm this.
> 
> ```
> Deployment failed. Correlation ID: 7216c8b3-d58e-46cf-9912-518a3dc54308. {
>   "status": "Failed",
>   "error": {
>     "code": "ResourceDeploymentFailure",
>     "message": "The resource operation completed with terminal provisioning state 'Failed'.",
>     "details": [
>       {
>         "code": "InvalidVhd",
>         "message": "The VHD for disk 'osdisk_d9edd9a8ee' with blob https://mycoolmachine.blob.core.windows.net/virtual-machines/osdisk_d9edd9a8ee.vhd has an unsupported virtual size of 30719.390625 MB. The size must be a whole number in (MBs)."
>       }
>     ]
>   }
> }
> ```

I get the same error with the current instructions.
